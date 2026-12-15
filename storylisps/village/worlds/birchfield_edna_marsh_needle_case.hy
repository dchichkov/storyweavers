"Edna's ten-centimetre surprise."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      case (v.fact "edna-marsh-needle-case")
      edna (v.fact "edna-marsh")
      tess (v.fact "tess-lark")
      lee (v.fact "lee-bell")
      home (v.fact "birchfield-31-kite-rise")
      street (v.fact "kite-rise")
      walk (v.fact "birch-walk")
      tray "needle-surprise-tray"
      bench "needle-surprise-bench"
      ruler "needle-surprise-ruler"
      card "needle-surprise-card"
      paper "needle-surprise-paper"
      cloth "needle-surprise-cloth")

(assert (and (= (case.one "owner") edna.id)
             (case.allowed? "shift" edna.id)
             (case.allowed? "take" edna.id)))
(assert (and (= (case.attribute "base") "wood")
             (= (case.attribute "form") "tube")
             (= (case.attribute "shape") "oval")
             (= (case.attribute "loan") "ask")))
(assert (and (= (get edna.fields "pronouns") "she")
             (= (get tess.fields "pronouns") "she")
             (= (get lee.fields "pronouns") "they")
             (= (get tess.fields "role") "tailor")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (case.one "kept-at") home.id)))
(assert (and (in walk.id (street.targets "joins"))
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("edna-marsh-needle-case" "edna-marsh" "tess-lark"
                     "lee-bell" "birchfield-31-kite-rise" "kite-rise" "birch-walk"))

(defn case-place [w]
  (at-item w case.id))

(defn reading [w]
  (cond
    (in "correct-reading" w.story)
      "The ends are at two and ten. The difference is eight centimetres."
    (in "repeat-reading" w.story)
      "The ends are at two and ten. Tess has repeated the mistake of calling the length ten centimetres."
    (in "read-card" w.story)
      "The card says ten centimetres, but nobody has checked the starting mark yet."
    True
      "The card says ten centimetres. Edna thinks that is too long."))

(defn paper-state [w]
  (cond
    (in "paper-end" w.story)
      "The folded paper cradle is on the tray, with the case in it."
    (in "paper-fit" w.story)
      "The case is in the folded paper cradle on the bench."
    (in "paper-crease" w.story)
      "The paper has raised sides and end tabs; the case has not been fitted into it yet."
    (in "paper-fold" w.story)
      "The paper is on the bench, folded to the corrected length."
    (in "try-fit" w.story)
      "The first paper cradle is on the bench. Its long base let the case slide out."
    True
      "The flat sheet is on the tray."))

(defn cloth-state [w]
  (cond
    (in "cloth-end" w.story)
      "The cloth sleeve is on the tray, with the case in its open end."
    (in "cloth-fit" w.story)
      "The case is in the cloth sleeve on the bench."
    (in "cloth-stitch" w.story)
      "The cloth is stitched into a sleeve on the bench; the case is not in it yet."
    (in "cloth-lay" w.story)
      "The cloth is folded on the bench, ready for sewing."
    True
      "The strip of cloth is on the tray."))

(defn choice-state [w]
  (cond
    (in "choose-paper" w.story)
      "Edna chose a folded paper cradle."
    (in "choose-cloth" w.story)
      "Edna chose a stitched cloth sleeve."
    (in "offer-plans" w.story)
      "Edna is thinking about a paper cradle and a cloth sleeve."
    True
      "Edna has not chosen what to make."))

(defn mistake-state [w]
  (cond
    (in "correct-reading" w.story)
      "Tess started at two and ended at ten. Taking away the starting mark gives eight, not ten."
    (in "repeat-reading" w.story)
      "Tess put one end at two and read ten at the other end. She treated ten as the whole length."
    (in "try-fit" w.story)
      "The first paper base was made to the number on the card. It was too long for the case."
    True
      "The card gives a length, but the measuring has not been repeated."))

(defn card-state [w]
  (if (in "mark-card" w.story)
    "The card is on the bench. Its old ten is crossed out, and eight is written beside it."
    "The card is on the tray with ten written on it."))

(setv story-type
  (connected-story
    "Edna's Ten-Centimetre Surprise"
    street.id
    "‘Ten centimetres? My case hasn't grown!’ Edna holds up a card on Kite Rise. Beside her, Tess has set out a ruler, paper and cloth on a tray. Edna has brought her small wooden needle case from home and placed it there too. She wants something that will stop it sliding; Tess wants to know why her familiar measurement looks so wrong."
    "Find the measuring mistake and help Edna make something for her case."
    {"paper-end" #("paper-cradle" "The paper cradle and its wooden case remain together on the tray.")
     "cloth-end" #("cloth-sleeve" "The stitched sleeve and its wooden case remain together on the tray.")}
    #((Beat "notice" "hear-surprise" edna.id
       "Edna taps the card with one finger. ‘I know this case in my hand. Ten looks much too long.’ She wants a small rest for it when she sets it down, not a bigger case to hide it in. The brown wood has a quiet shine in the soft light. Tess, standing by the tray, says she wrote the number herself."
       "Edna questioned the number and described what she wants."
       :pattern "hear the surprise from ?thing")
      (Beat "read-card" "read-number" tess.id
       "Tess turns the card toward you. ‘I measured it, then wrote ten. I do this sort of thing every day.’ Her low voice grows quieter. She has a strip of paper ready to fold and a strip of cloth beside it. ‘Let's try the number before we throw it out. If it works, Edna can have her rest at once.’"
       "Tess offered the written length for a trial."
       :after #("notice") :pattern "read the number with ?thing")
      (Beat "try-fit" "try-long-base" edna.id
       "You fold the paper into a shallow rest with a ten-centimetre base and set it on the bench. Edna lays her case on it. At a slight tilt the case slides along the extra space and slips off the end. She catches it and returns it to the tray. ‘That is not the rest I had in mind,’ she says."
       "The first paper rest failed; the paper remains on the bench."
       :after #("read-card")
       :reveal #(#(paper bench) #(case.id tray))
       :pattern "try the long base with ?thing")
      (Beat "repeat-reading" "repeat-measure" tess.id
       "Tess puts the ruler beside the case on the tray. One end lines up with the mark two, and the other with ten. ‘There. Ten again,’ she says. Then she stops, holding a finger over the first mark. ‘Oh. I read the far end as if I had started at zero.’ You can see exactly how she got her number."
       "Tess reproduced the reading from two to ten."
       :after #("try-fit") :pattern "repeat the measure with ?thing")
      (Beat "correct-reading" "correct-measure" tess.id
       "You point from the two to the ten, counting the space between the marks. Tess follows along: eight centimetres. She slides the ruler onto the bench beside the paper. ‘Eight, not ten. I was so sure I didn't look at where I started.’ Edna smiles. ‘The case can stay the size it was this morning, then.’"
       "The measured length is eight centimetres; the ruler is on the bench."
       :after #("repeat-reading") :reveal #(#(ruler bench))
       :pattern "count the space with ?thing")
      (Beat "offer-plans" "offer-rests" edna.id
       "You show Edna two ways to use the corrected length. The paper can be folded into a cradle with ends to stop the case sliding. The cloth can be folded and stitched into an open sleeve. Tess touches the cloth. ‘I like a good seam.’ Edna studies the paper too. Neither piece has been made into its finished shape."
       "Edna considered a paper cradle and a cloth sleeve."
       :after #("correct-reading") :pattern "offer two rests to ?thing")

      (Beat "choose-paper" "choose-paper" edna.id
       "Edna points to the paper. ‘I want to see the wood while it rests. Let's make the cradle.’ Tess nods, though her hand is still near the cloth. ‘We can give it little ends instead of a seam.’ The paper is still on the bench, just as it was after the failed trial; choosing has not folded it again."
       "Edna chose the paper cradle."
       :after #("offer-plans") :group "rest-choice"
       :pattern "choose the paper with ?thing")
      (Beat "paper-fold" "fold-paper" edna.id
       "You press the first fold flat, then use the marks on the ruler to fold a base eight centimetres long. Edna holds one corner while you bring the other over. The paper gives a crisp little sound. ‘Much shorter,’ she says. The sheet stays on the bench, with the case still separate on the tray."
       "The paper was folded to the corrected length."
       :after #("choose-paper") :pattern "fold the paper with ?thing")
      (Beat "paper-crease" "crease-paper" tess.id
       "Tess shows you how to make a sharp crease with a fingernail. You raise the long sides, then fold small tabs at the ends. The paper will still open at the top, but the tabs stand across the short way. Tess gives one a gentle push. It bends and comes up again. ‘Not a seam,’ she says, ‘but it has some spring.’"
       "The paper cradle gained sides and end tabs."
       :after #("paper-fold") :pattern "crease the ends with ?thing")
      (Beat "paper-fit" "fit-paper" edna.id
       "Edna lifts her own case from the tray and lowers it into the paper cradle on the bench. You tilt the bench side of the paper just a little. The case meets an end tab instead of slipping out. Its brown wood is visible between the raised sides. Edna touches the tab. ‘I can still reach it easily,’ she says."
       "Edna placed the case in the paper cradle."
       :after #("paper-crease") :reveal #(#(case.id paper))
       :pattern "fit the cradle with ?thing")
      (Beat "paper-end" "finish-paper" edna.id
       "You lift the paper cradle by its broad base and set it on the tray, with the case still inside. Edna watches the end tabs, then gives the tray a small, careful turn. The case stays in place and its plain wooden face remains in view. Tess smiles. ‘I'll look at both ends of a ruler next time.’"
       "The paper cradle and case rest on the tray."
       :after #("paper-fit") :reveal #(#(paper tray))
       :pattern "settle the cradle with ?thing")

      (Beat "choose-cloth" "choose-cloth" edna.id
       "Edna points to the cloth. ‘I'd like a soft sleeve. Leave one end open so I can reach the case.’ Tess grins at the chance to sew. She moves no material yet; the cloth remains on the tray and the first paper rest remains on the bench. ‘We'll use the eight, not my ten,’ she says."
       "Edna chose the cloth sleeve."
       :after #("offer-plans") :group "rest-choice"
       :pattern "choose the cloth with ?thing")
      (Beat "cloth-lay" "fold-cloth" tess.id
       "You carry the strip of cloth from the tray to the bench and fold it around the corrected length, leaving a little cloth beyond the end for a seam. Tess holds the edge while you smooth the folded cloth. The soft cloth has no sharp paper crease. Edna keeps her case on the tray until the sleeve is ready."
       "The cloth is folded on the bench for sewing."
       :after #("choose-cloth") :reveal #(#(cloth bench))
       :pattern "fold the cloth with ?thing")
      (Beat "cloth-stitch" "stitch-cloth" tess.id
       "Tess guides your hand as you stitch along the side and across one short end. The other end stays open. You pull the last stitch snug, and she turns the soft sleeve so the seam sits inside. ‘There,’ she says. ‘A seam I can be pleased with.’ The empty sleeve rests on the bench beside the paper."
       "The folded cloth became an open-ended stitched sleeve."
       :after #("cloth-lay") :pattern "stitch the sleeve with ?thing")
      (Beat "cloth-fit" "fit-cloth" edna.id
       "Edna lifts her case from the tray and slides it into the open end of the sleeve on the bench. A little brown wood remains visible, so she can grip it. You steady the cloth while she tests the fit. She draws the case partway out and slides it back. ‘That is soft, and I can still get hold of it.’"
       "Edna placed the case in the cloth sleeve."
       :after #("cloth-stitch") :reveal #(#(case.id cloth))
       :pattern "fit the sleeve with ?thing")
      (Beat "cloth-end" "finish-cloth" edna.id
       "You carry the sleeve to the tray and set it down with the case still inside. Edna turns the open end toward herself and touches the bit of wood showing there. Tess runs a finger along the seam. ‘It took a little longer than a fold,’ she says. Edna smiles. ‘I wanted something soft enough to hold.’"
       "The cloth sleeve and case rest on the tray."
       :after #("cloth-fit") :reveal #(#(cloth tray))
       :pattern "settle the sleeve with ?thing")

      (Beat "case-detail" "hear-case" edna.id
       "‘It's a small wooden tube,’ Edna says. ‘The sides are smooth and the ends are round. I keep needles in it, and I know the feel of it without looking for a mark.’ She holds out her hand to show the size she means. ‘I brought it out myself. I want to be able to pick it up again easily.’"
       "Edna described her case and how she uses it."
       :after #("notice") :pattern "hear about the case from ?thing")
      (Beat "start-detail" "discuss-start" tess.id
       "Tess draws a short line in the air with her finger. ‘A number at the far end isn't always the length. If I start at two, I have to leave those first two out.’ She gives a quick, disappointed smile. ‘I can measure all morning and still make that mistake if I only look at one end.’"
       "Tess explained why the starting mark matters."
       :after #("repeat-reading") :pattern "discuss the starting mark with ?thing")
      (Beat "lee-detail" "hear-lee" lee.id
       "Lee stands on Birch Walk with a bit of paper folded between their fingers. They open it and make a fresh crease. ‘I like folds because I can undo them and try again,’ they say. The paper gives a small crackle. ‘A really sharp crease helps the sides stand up, but I don't always get it right the first time.’"
       "Lee spoke about making and changing a paper fold."
       :pattern "hear about folds from ?thing")
      (Beat "mark-card" "mark-correction" tess.id
       "You cross out the ten on the card and write eight beside it, leaving the old number visible. Tess moves the card from the tray to the bench. ‘Good. Now I can see what I did as well as the answer.’ The crossed-out number is still legible; it will not be mistaken for the new length at a glance."
       "The corrected card is on the bench."
       :after #("correct-reading") :reveal #(#(card bench))
       :pattern "mark the correction with ?thing")
      (Beat "wood-detail" "hear-wood" edna.id
       "Edna rubs her fingertips together. ‘The wood has a warm feel. I like the plain face; I don't need a picture on it to know it's mine.’ Her voice is quiet, but she looks pleased. ‘A rest should let me get to the case without having to search for an end or turn it over and over.’"
       "Edna described the feel of the wood and the grip she wants."
       :after #("notice") :pattern "hear about the wood from ?thing"))
    :rooms [street.id walk.id home.id]
    :closed [home.id]
    :cast {edna.id street.id tess.id street.id lee.id walk.id}
    :props {case.id tray tray street.id bench street.id ruler tray card tray
            paper tray cloth tray}
    :local {tray (Entity "feature" "the small tray" #("tray")
                         "A small tray with room for the case and some light materials.")
            bench (Entity "feature" "the work bench" #("bench")
                          "A small bench set beside the public path.")
            ruler (Entity "feature" "the marked ruler" #("ruler")
                          "A ruler with numbered centimetre marks.")
            card (Entity "feature" "the number card" #("card")
                         "A small card for the measured length.")
            paper (Entity "feature" "the paper sheet" #("paper" "sheet")
                          "A sheet of paper for making a rest.")
            cloth (Entity "feature" "the cloth strip" #("cloth" "strip")
                          "A soft strip of cloth for making a sleeve.")}
    :fixtures [case.id tray bench ruler card paper cloth]
    :open-holders {tray "on" bench "on" paper "in" cloth "in"}
    :aliases {edna.id #("edna") tess.id #("tess") lee.id #("lee")
              case.id #("needle case" "case")}
    :answers {"where is ednas needle case" case-place
              "what is the reading" reading
              "what happened to the paper" paper-state
              "what happened to the cloth" cloth-state
              "what did edna choose" choice-state
              "how was the mistake made" mistake-state
              "what is on the card" card-state
              "where is the ruler" (fn [w] (at-item w ruler))}
    :village v))

(setv common
  #("hear the surprise from edna marsh"
    "where is ednas needle case"
    "read the number with tess lark"
    "try the long base with edna"
    "what happened to the paper"
    "repeat the measure with tess"
    "how was the mistake made"
    "count the space with tess"
    "what is the reading"
    "offer two rests to edna"))

(setv paper-route
  #("choose the paper with edna"
    "what did edna choose"
    "fold the paper with edna"
    "crease the ends with tess"
    "fit the cradle with edna"
    "where is ednas needle case"
    "settle the cradle with edna"))

(setv cloth-route
  #("choose the cloth with edna"
    "what did edna choose"
    "fold the cloth with tess"
    "stitch the sleeve with tess"
    "fit the sleeve with edna"
    "where is ednas needle case"
    "settle the sleeve with edna"))

(setv walkthroughs
  {"paper-end" (+ common paper-route)
   "cloth-end" (+ common cloth-route)})

(setv optional-walkthroughs
  {"paper-end"
    (+ common
       #("hear about the case from edna"
         "discuss the starting mark with tess"
         "mark the correction with tess"
         "what is on the card"
         "hear about the wood from edna"
         "go to birch walk"
         "hear about folds from lee bell"
         "go to kite rise")
       paper-route)
   "cloth-end"
    (+ common
       #("go to birch walk"
         "hear about folds from lee"
         "go to kite rise"
         "hear about the case from edna"
         "discuss the starting mark with tess"
         "mark the correction with tess"
         "where is the ruler"
         "hear about the wood from edna")
       cloth-route)})
