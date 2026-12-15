"A broken label outside Rosa's blue door."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "hazelcross-31-clock-lane")
      street (v.fact "clock-lane")
      rosa (v.fact "rosa-dale")
      femi (v.fact "femi-blake")
      inez (v.fact "inez-vega"))

(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))
(assert (= (home.one "street") street.id))
(assert (and (in rosa.id (femi.targets "neighbor"))
             (in rosa.id (inez.targets "neighbor"))))
(assert (and (= (get rosa.fields "pronouns") "she")
             (= (get femi.fields "pronouns") "he")
             (= (get inez.fields "pronouns") "she")))

(setv entry-room street.id
      anchor-facts #("hazelcross-31-clock-lane" "clock-lane" "rosa-dale" "femi-blake" "inez-vega")
      tray "label-fall-tray"
      label "label-fall-label"
      chip "label-fall-chip"
      sheet "label-fall-sheet"
      ledge "label-fall-ledge")

(defn chip-place [w]
  (at-item w chip))

(defn label-place [w]
  (at-item w label))

(defn sheet-place [w]
  (at-item w sheet))

(defn chip-story [w]
  (cond
    (in "press-chip" w.story) "The piece has been pressed onto the label with paste."
    (in "set-chip" w.story) "The piece is in place on the label, but it has not been pressed with paste yet."
    (in "lay-chip" w.story) "The piece is on the sheet, separate from the label."
    (in "separate-chip" w.story) "The piece came away from the label after Femi's wrong fit. There is a new pale scuff on it."
    (in "try-fit" w.story) "Femi tried the piece against the label. His guess left a pale scuff."
    (in "find-chip" w.story) "You found the piece in Rosa's cuff and placed it on the tray."
    True "The piece fell out of sight when the label broke."))

(defn choice-story [w]
  (cond
    (in "choose-mend" w.story) "Rosa chose to mend the label now."
    (in "choose-keep" w.story) "Rosa chose to keep the broken edges separate for now."
    (in "weigh" w.story) "Rosa has heard both plans, but she has not chosen yet."
    True "Rosa has not chosen what to do with the broken label."))

(defn stripe-story [w]
  (cond
    (not (in "find-stripe" w.story))
      "No one has pointed out the blue stripe at the broken edge yet."
    (in "press-chip" w.story)
      "The blue stripe helped show the fit. The pressed piece now covers part of it."
    (in "set-chip" w.story)
      "The blue stripe helped show the fit. The piece is resting over part of it, without paste yet."
    True
      "The blue stripe runs to the broken edge. With the piece separate, its matching blue end can be seen."))

(defn femi-story [w]
  (cond
    (in "separate-chip" w.story)
      "Femi first tried the piece the wrong way. He noticed a pale scuff, and you separated the pieces again."
    (in "notice-scuff" w.story)
      "Femi has noticed the scuff from his wrong fit; the piece has not been separated again yet."
    (in "try-fit" w.story)
      "Femi tried the piece against the label, but the fit has not yet been checked."
    True
      "Femi has not tried the piece against the label yet."))

(setv story-type
  (connected-story
    "Rosa's Blue Stripe"
    street.id
    "A tiny piece of wood drops out of sight as Rosa's plant label breaks in her hands. She stands on Clock Lane outside the blue trim of 31 Clock Lane, with a tray resting on a low ledge. Femi and Inez have stopped beside her. Rosa wants the name on the label back in use; Inez wants to see how the wood broke."
    "Find the piece, learn what the broken edges show, and help Rosa act on her choice."
    {"mend-end" #("label-mended" "Rosa smiles at the label. Quietly, she says, “Next time I'll plant the pencil.”")
     "keep-end" #("break-kept" "Inez looks at the two pieces. Quietly, she says, “I'll ask the bean seeds to wait.”")}
    #(
      (Beat "find-chip" "find-chip" rosa.id
        "Rosa holds out her sleeve. A small pale piece is caught in the turned edge of her cuff, beside a blue thread. You lift it free and set it on the tray, next to the broken wooden label. ‘That's it,’ Rosa says. The name on the label is still readable, but one end is rough. Inez leans close without touching either piece."
        "You found the piece and placed it beside the label."
        :reveal #(#(chip tray))
        :pattern "find the chip with ?thing")

      (Beat "try-fit" "try-fit" femi.id
        "Femi bends over the tray. ‘That end goes there, I think.’ He turns the piece and slides it against the break, blue side up. It sits on the label, but one corner stands a little high. He presses lightly with one finger. Rosa starts to reach for her paste, then waits when Inez says, ‘Let's see that corner first.’"
        "Femi tried a fit and left the piece resting on the label."
        :after #("find-chip")
        :reveal #(#(chip label))
        :pattern "test the chip with ?thing")

      (Beat "notice-scuff" "notice-scuff" inez.id
        "Inez points to a pale line at the high corner. ‘That wasn't there when I saw the piece in Rosa's cuff.’ Femi lifts his finger. The line is a fresh scuff where the two edges rubbed; the blue ends do not meet. ‘I was too quick,’ he says. He wants to mend it, but now he wants to see the other side first."
        "Inez noticed the scuff from Femi's wrong fit."
        :after #("try-fit")
        :pattern "show the high corner to ?thing")

      (Beat "separate-chip" "separate-chip" femi.id
        "At Femi's suggestion, you lift the piece away by its broad end and return it to the tray. The pale scuff is visible on the piece, and the label lies flat again. Femi keeps his hands clear. ‘I thought a quick fit would help,’ he says. ‘It did show us something, but not the thing I meant to show.’"
        "You separated the piece after the wrong fit."
        :after #("notice-scuff")
        :reveal #(#(chip tray))
        :pattern "separate the pieces with ?thing")

      (Beat "find-stripe" "find-stripe" rosa.id
        "Rosa turns the label just enough for the light to catch a thin blue stripe running toward the break. There is a short blue end on the piece too, on the side Femi had turned away. ‘I painted that line beside the name,’ she says. You can see how the blue ends might meet without pushing the pieces together again."
        "Rosa showed the matching blue ends."
        :after #("separate-chip")
        :pattern "trace the blue stripe with ?thing")

      (Beat "hear-witness" "hear-witness" inez.id
        "‘I saw Rosa lift the label before it broke,’ Inez says. ‘It bent at that end, and then the piece fell. I didn't see what made the bend start.’ She points out the old dark edge and the new pale scuff as two different things. Femi nods. ‘I can account for the scuff. I can't account for the first bend.’"
        "Inez described the bend she saw and the start she missed."
        :after #("find-stripe")
        :pattern "hear the bend from ?thing")

      (Beat "weigh" "weigh" rosa.id
        "Rosa has a little paste with her and wants the name back beside her bean seeds. Femi says the blue ends give him a better way to fit the piece. Inez would rather keep both edges apart on a sheet, so Rosa can show someone the break before covering it. Rosa looks from one to the other. ‘Will you help me choose?’"
        "Rosa considered mending now or keeping the edges visible."
        :after #("hear-witness")
        :pattern "weigh the two plans with ?thing")

      (Beat "choose-mend" "choose-mend" rosa.id
        "‘Let's mend it now,’ Rosa says. ‘I know the scuff is new, and I know Inez didn't see the start. I still want the label back in use.’ Femi offers to guide the blue ends while you place the piece. Inez makes room at the tray. The pieces remain apart while Rosa opens her little pot of paste."
        "Rosa chose to mend; the pieces remain separate."
        :after #("weigh")
        :group "label-choice"
        :pattern "choose the mend with ?thing")

      (Beat "set-chip" "set-chip" rosa.id
        "You turn the piece so its blue end faces the stripe, then set it against the label. Femi watches the corner instead of pressing it. This time the blue ends meet and the piece rests level. ‘There,’ Rosa says, holding the paste ready. The piece is on the label, but it has not been fixed down with paste."
        "You placed the piece in the new fit without paste."
        :after #("choose-mend")
        :reveal #(#(chip label))
        :pattern "fit the chip with ?thing")

      (Beat "press-chip" "press-chip" femi.id
        "Rosa touches a little paste to the join, and you press the piece where Femi points. He counts slowly while you hold it. When you lift your finger, the piece stays on the label. A little of the blue stripe is covered at the join. Inez watches the new edge and says nothing for a moment; then she gives Rosa a small nod."
        "The piece was fixed with paste and pressed onto the label."
        :after #("set-chip")
        :pattern "press the join with ?thing")

      (Beat "place-label" "place-label" rosa.id
        "Rosa lifts the label by its whole end and sets it on the ledge in the light. The attached piece goes with it. ‘I'll leave it here a little while before I use it,’ she says. Femi keeps the tray clear of the join. Inez can still see the name, though part of the blue stripe is under the piece."
        "Rosa placed the mended label on the ledge."
        :after #("press-chip")
        :reveal #(#(label ledge))
        :pattern "rest the label with ?thing")

      (Beat "mend-end" "mend-end" rosa.id
        "Rosa reads the name aloud and touches the ledge beside the label, not the join. Femi grins at his own finger, the one that made the scuff. ‘That finger can wait for the paste to dry,’ he says. Inez asks Rosa to tell her when the label goes back beside the bean seeds. Rosa says she will."
        "The mended label rests on the ledge."
        :after #("place-label")
        :pattern "leave the mend with ?thing")

      (Beat "choose-keep" "choose-keep" rosa.id
        "Rosa closes the little pot of paste. ‘I'd like to show the break before we cover it,’ she says. ‘The bean seeds can wait for their label.’ Inez offers a clean sheet from her pocket, and Femi asks where Rosa would like the pieces. For now the piece and the label stay apart on the tray; no one has moved either one."
        "Rosa chose to keep the edges visible; the pieces remain on the tray."
        :after #("weigh")
        :group "label-choice"
        :pattern "choose the broken edges with ?thing")

      (Beat "spread-sheet" "spread-sheet" inez.id
        "Inez unfolds a clean sheet and spreads it on the empty side of the tray. A fold down the middle makes two places. ‘One for each piece,’ she says. The breeze lifts a corner, so she smooths it with her palm. Rosa holds the tray steady. The piece and the label are still beside the sheet, not on it."
        "Inez spread the sheet on the tray."
        :after #("choose-keep")
        :reveal #(#(sheet tray))
        :pattern "spread the sheet with ?thing")

      (Beat "lay-chip" "lay-chip" rosa.id
        "You lift the piece by its broad end and lay it on one side of the sheet. The blue end and the pale scuff both show. Rosa holds down the paper while you take your hand away. ‘Now I can point to the scuff and tell someone when it happened,’ she says. Femi looks glad that she can tell the difference."
        "You moved the piece onto the sheet."
        :after #("spread-sheet")
        :reveal #(#(chip sheet))
        :pattern "lay the chip with ?thing")

      (Beat "lay-label" "lay-label" inez.id
        "Inez indicates the other side of the fold. You place the label there, with its broken end facing the piece but a clear space between them. The two blue ends can be compared without touching. ‘That space matters,’ Inez says. Rosa reads the name across the sheet and decides she can remember it until the label is ready."
        "You placed the label separately from the piece on the sheet."
        :after #("lay-chip")
        :reveal #(#(label sheet))
        :pattern "lay the label with ?thing")

      (Beat "keep-end" "keep-end" inez.id
        "With Rosa holding one edge and you holding the other, the sheet travels from the tray to the ledge. The label and piece remain on their separate sides of the fold. Femi sets the empty tray down and looks at the space between the blue ends. Rosa has not mended the break; she can still show both edges."
        "The separate pieces rest on the sheet on the ledge."
        :after #("lay-label")
        :reveal #(#(sheet ledge))
        :pattern "shelter the pieces with ?thing")

      (Beat "label-memory" "label-memory" rosa.id
        "Rosa says she painted the blue stripe so she could find the right end of the label among her other things. ‘I thought the name was enough, but I kept picking it up the wrong way.’ She laughs at herself. The name is for her bean seeds. She would like to use the label again, even if that has to wait."
        "Rosa explained the stripe and the name."
        :after #("find-chip")
        :pattern "ask ?thing about the stripe")

      (Beat "femi-thought" "femi-thought" femi.id
        "Femi rubs his thumb against his palm. ‘When a piece seems to fit at first, I want to make it stay. That corner taught me to look before I press.’ He says the blue paint is useful because the two ends can be compared. He does not claim that the paint tells anyone what started the first bend."
        "Femi explained why he changed his mind about a quick fit."
        :after #("separate-chip")
        :pattern "ask ?thing about the corner")

      (Beat "inez-memory" "inez-memory" inez.id
        "Inez holds her hands a little way apart to show the bend she remembers. ‘I saw it happen, but I was looking at Rosa's face just before that. I won't say I saw the start.’ She has a soft voice, and Femi has to lean in to hear her. He thanks her for saying exactly which part she missed."
        "Inez distinguished the bend she saw from its unseen start."
        :after #("hear-witness")
        :pattern "ask ?thing about her view")

      (Beat "rosa-wish" "rosa-wish" rosa.id
        "‘I want the name where I can use it,’ Rosa says, ‘and I want to know what people can really see in that break.’ She looks toward her blue door, then back to the others. ‘Those aren't quite the same wish.’ Femi smiles. Inez says a piece of wood can keep people talking for a long time."
        "Rosa described two different things she wanted."
        :after #("weigh")
        :pattern "ask ?thing about her wishes")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {rosa.id street.id femi.id street.id inez.id street.id}
    :props {tray ledge label tray chip None sheet None ledge street.id}
    :local {tray (Entity "feature" "the tray" #("tray")
              "A shallow tray with room for the label and a sheet.")
            label (Entity "feature" "the wooden label" #("label")
              "A wooden plant label with a name and a thin blue stripe.")
            chip (Entity "feature" "the chip" #("chip")
              "A small piece of pale wood with a short blue end.")
            sheet (Entity "feature" "the paper sheet" #("sheet" "paper")
              "A clean sheet of paper with a fold down the middle.")
            ledge (Entity "feature" "the low ledge" #("ledge")
              "A low ledge beside the public path, with room for the tray.")}
    :fixtures [tray label chip sheet ledge]
    :open-holders {tray "on" label "on" sheet "on" ledge "on"}
    :aliases {rosa.id #("rosa") femi.id #("femi") inez.id #("inez")}
    :answers {"where is the chip" chip-place
              "where is the label" label-place
              "where is the sheet" sheet-place
              "what happened to the chip" chip-story
              "what has rosa chosen" choice-story
              "what can the stripe show" stripe-story
              "what did femi try" femi-story}
    :village v))

(setv common
  #("find the chip with rosa"
    "where is the chip"
    "test the chip with femi"
    "where is the chip"
    "show the high corner to inez"
    "separate the pieces with femi"
    "where is the chip"
    "trace the blue stripe with rosa"
    "hear the bend from inez"
    "weigh the two plans with rosa"))

(setv mend-tail
  #("choose the mend with rosa"
    "where is the chip"
    "fit the chip with rosa"
    "where is the chip"
    "press the join with femi"
    "where is the chip"
    "rest the label with rosa"
    "where is the chip"
    "leave the mend with rosa"))

(setv keep-tail
  #("choose the broken edges with rosa"
    "where is the chip"
    "spread the sheet with inez"
    "where is the chip"
    "lay the chip with rosa"
    "where is the chip"
    "lay the label with inez"
    "where is the chip"
    "shelter the pieces with inez"))

(setv walkthroughs
  {"mend-end" (+ common mend-tail)
   "keep-end" (+ common keep-tail)})

(setv optional-walkthroughs
  {"mend-end" (+ common
                 #("ask rosa about the stripe"
                   "ask femi about the corner"
                   "ask inez about her view"
                   "ask rosa about her wishes")
                 mend-tail)
   "keep-end" (+ common
                 #("ask rosa about the stripe"
                   "ask femi about the corner"
                   "ask inez about her view"
                   "ask rosa about her wishes")
                 keep-tail)})
