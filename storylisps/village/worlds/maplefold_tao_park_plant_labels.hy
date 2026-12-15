"Two Trays on Elm Turn"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      labels (v.fact "tao-park-plant-labels")
      tao (v.fact "tao-park")
      lise (v.fact "lise-clay")
      sami (v.fact "sami-park")
      home (v.fact "maplefold-27-elm-turn")
      street (v.fact "elm-turn")
      left "elm-label-left-tray"
      right "elm-label-right-tray"
      left-wrap "elm-label-left-parcel"
      right-wrap "elm-label-right-parcel"
      rough "elm-label-rough-board"
      smooth "elm-label-smooth-board")

(assert (= (labels.one "owner") tao.id))
(assert (and (= (labels.attribute "base") "wood")
             (= (labels.attribute "shape") "oval")
             (labels.allowed? "lend" tao.id)))
(assert (and (= (get tao.fields "pronouns") "he")
             (= (get lise.fields "pronouns") "she")
             (in lise.id (sami.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (street.attribute "access") "open")
             (in "acorn-row" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("tao-park-plant-labels" "tao-park" "lise-clay"
                     "sami-park" "maplefold-27-elm-turn" "elm-turn" "acorn-row"))

(defn label-place [w]
  (at-item w labels.id True))

(defn first-guess [w]
  (cond
    (in "open-left" w.story)
    "Lise guessed that the left parcel was ready. When it was opened, the board inside was still rough."
    (in "notice" w.story)
    "Lise has guessed that the left parcel is ready, but nobody has opened it yet."
    True
    "Lise hasn't said which parcel she thinks is ready."))

(defn writing-plan [w]
  (if (in "suggest-writing" w.story)
    "You suggested writing on the wrapping. Lise didn't want marks on cloth she uses again."
    "Nobody has suggested writing on the wrapping yet."))

(defn signal-meaning [w]
  (cond
    (in "mark-rough" w.story)
    "The agreed signal is that the label marks the tray with the rough board. Its present position may be different."
    (in "mark-smooth" w.story)
    "The agreed signal is that the label marks the tray with the smooth board. Its present position may be different."
    (in "compare" w.story)
    "Either tray could be marked, but nobody has chosen what the label will mean."
    True
    "The label doesn't yet stand for either tray."))

(defn rough-place [w]
  (cond
    (not (in "open-left" w.story)) "The left parcel hasn't been opened here yet."
    (= (.get w.positions rough) left-wrap) "The rough board is inside the left parcel."
    True (at-item w rough)))

(defn smooth-place [w]
  (cond
    (not (in "open-right" w.story)) "The right parcel hasn't been opened here yet."
    (= (.get w.positions smooth) right-wrap) "The smooth board is inside the right parcel."
    True (at-item w smooth)))

(setv story-type
 (connected-story
  "Two Trays on Elm Turn"
  street.id
  "A cloth parcel tips on a tray with a soft thump. Lise catches its corner just before it falls onto Elm Turn. Beside it is another parcel, wrapped in the same gray cloth. ‘One is ready to collect,’ she says. ‘The other still needs work. I thought I'd know which was which.’ Tao stops beside her, looking from one parcel to the other."
  "Help Lise tell her two parcels apart, using something Tao is willing to lend."
  {"rough-end" #("rough-tray-marked" "Lise has a signal for the board that still needs work.")
   "smooth-end" #("smooth-tray-marked" "Lise has a signal for the board that is ready to collect.")}
  #(
   (Beat "notice" "notice-parcels" lise.id
    "Lise steadies the parcel with the flat of her hand. ‘I think this left one is ready,’ she says. ‘I need to leave the other for sanding, then come back for the finished board.’ Tao looks at the two folds. ‘They look like the same parcel twice.’ Lise gives a short laugh, but keeps a hand on each tray."
    "Lise guessed the left parcel was ready." :pattern "point out the parcels to ?thing")

   (Beat "suggest-writing" "suggest-writing" lise.id
    "You suggest writing on the gray cloth. Lise shakes her head. ‘I use these wraps again. I don't want a word on one for every board I carry.’ She turns a fold back with one finger, then stops. ‘I should have checked before I said which was ready.’ Tao offers to hold the tray steady while you open it."
    "Lise declined writing on her reusable wrapping."
    :after #("notice") :pattern "suggest writing on the wraps to ?thing")

   (Beat "open-left" "open-left-parcel" lise.id
    "You lift the left fold while Tao steadies the tray. A pale board appears, and Lise runs a fingertip over its edge. It catches. ‘Oh. This is the one that needs sanding.’ She smiles at her own mistake. ‘I'd have taken the wrong one if I'd trusted that fold.’ The rough board rests in sight on the left tray."
    "The left board was revealed and found to be rough."
    :after #("suggest-writing") :reveal #(#(rough left))
    :pattern "open the left parcel with ?thing")

   (Beat "open-right" "open-right-parcel" lise.id
    "Lise opens the right wrap. This board has a smooth edge; her finger runs along it without catching. The clean wood smells slightly of the shop. ‘That's the one I can collect,’ she says. Tao points to the two gray folds. ‘Once they're closed, we'll have the same problem again.’ Both boards are visible on their trays."
    "The right board was revealed and found to be smooth."
    :after #("open-left") :reveal #(#(smooth right))
    :pattern "open the right parcel with ?thing")

   (Beat "compare" "compare-boards" lise.id
    "You compare the edges once more. Lise wants to close the wraps against dust, but she also wants a way to tell the trays apart at a glance. Tao touches his pocket and has an idea. ‘My plant label is green. It could stand for one tray, without writing on your cloth.’ Lise looks interested. ‘Either tray could use a sign.’"
    "Tao proposed using his label as a tray signal."
    :after #("open-right") :pattern "compare the boards with ?thing")

   (Beat "ask-label" "ask-about-label" tao.id
    "‘It's my plant label,’ Tao says. ‘I keep it on the shelf at home. It's small and green, with a plain face, so we can use its place rather than write on it.’ He is happy to lend it for Lise's two trays. ‘I'll bring it out. You can decide which tray it should mark, as long as we all know what that means.’"
    "Tao agreed to lend his label for the trays."
    :after #("compare") :pattern "ask ?thing about his label")

   (Beat "fetch-label" "fetch-label" tao.id
    "Tao goes along the front path and returns with his plant label in his hand. The small oval is green, with a round edge and a plain face. He turns it over; the back is plain too. ‘No plant name to cover up,’ he says. Lise holds out her palm for a closer look, and Tao shows it to her without letting go."
    "Tao brought his label out from home."
    :after #("ask-label") :reveal #(#(labels.id tao.id))
    :pattern "wait for the label with ?thing")

   (Beat "borrow-label" "borrow-label" tao.id
    "Tao places the little label in your hand. Its wood feels light and dry. ‘Please use it for this, then I'll collect it later,’ he says. Lise points to the open trays. ‘Mark the rough one if that helps you remember work still to do, or the smooth one if it helps me find what I came for. Tell us which.’"
    "Tao lent the label to the visitor."
    :after #("fetch-label") :reveal #(#(labels.id "pack"))
    :pattern "borrow the label from ?thing")

   (Beat "mark-rough" "mark-rough-tray" left
    "You lay Tao's green label on the left tray beside the rough board. ‘Green means this one still needs work,’ you say. Tao repeats the words, then points to the smooth board on the other tray. ‘So that one is ready.’ Lise nods. The label lies flat, clear of the fold she will use to wrap the rough board."
    "The label was placed on the rough board's tray."
    :after #("borrow-label") :carry #(labels.id)
    :reveal #(#(labels.id left)) :group "tray-signal"
    :pattern "mark the rough place on ?thing")

   (Beat "test-rough" "test-rough-signal" lise.id
    "Lise turns away for a moment, then looks back at the trays. ‘Green is the one I must sand,’ she says, pointing to the left. Tao asks which one she can collect now. She points to the right without touching either board. ‘That works for me. I nearly trusted a fold before; this time I know what the sign means.’"
    "Lise used the rough-tray signal to identify both boards."
    :after #("mark-rough") :pattern "test the rough signal with ?thing")

   (Beat "wrap-rough" "wrap-rough-board" lise.id
    "You help Lise fold the left cloth around the rough board. She tucks the edge under without moving the label. The board disappears inside its wrap; the green oval remains on the tray beside it. ‘I can carry this one back to the shop when I'm ready to sand,’ she says. The smooth board is still on its own tray."
    "The rough board was wrapped on the left tray."
    :after #("test-rough") :reveal #(#(rough left-wrap))
    :pattern "wrap the rough board with ?thing")

   (Beat "rough-end" "finish-rough-signal" tao.id
    "Tao looks at Lise's careful fold. ‘I use that label for plant names,’ he says, ‘but a place can tell us something too.’ Lise taps the edge of the left tray. ‘This time it tells me where the work is.’ She thanks you both and reaches for the smooth board, ready to collect it when she has her hands free."
    "Lise can use the agreed rough-tray signal."
    :after #("wrap-rough") :pattern "finish the rough signal with ?thing")

   (Beat "mark-smooth" "mark-smooth-tray" right
    "You lay Tao's green label on the right tray beside the smooth board. ‘Green means this is the one ready to collect,’ you say. Lise points to the left tray. ‘And that one still needs sanding.’ Tao repeats the words with a quick smile. The label rests flat, clear of the fold around the smooth board."
    "The label was placed on the smooth board's tray."
    :after #("borrow-label") :carry #(labels.id)
    :reveal #(#(labels.id right)) :group "tray-signal"
    :pattern "mark the ready place on ?thing")

   (Beat "test-smooth" "test-smooth-signal" lise.id
    "Lise turns away for a moment, then looks back at the trays. ‘Green is the one I can collect,’ she says, pointing to the right. Tao asks which one still needs work. She points to the left without touching either board. ‘That works for me. I nearly trusted a fold before; this time I know what the sign means.’"
    "Lise used the smooth-tray signal to identify both boards."
    :after #("mark-smooth") :pattern "test the ready signal with ?thing")

   (Beat "wrap-smooth" "wrap-smooth-board" lise.id
    "You help Lise fold the right cloth around the smooth board. She tucks the edge under without moving the label. The board disappears inside its wrap; the green oval remains on the tray beside it. ‘This is the one I came to collect,’ she says. The rough board is still on its own tray, its edge catching the soft light."
    "The smooth board was wrapped on the right tray."
    :after #("test-smooth") :reveal #(#(smooth right-wrap))
    :pattern "wrap the ready board with ?thing")

   (Beat "smooth-end" "finish-smooth-signal" tao.id
    "Tao looks at Lise's careful fold. ‘I use that label for plant names,’ he says, ‘but a place can tell us something too.’ Lise taps the edge of the right tray. ‘This time it tells me where to find the finished board.’ She thanks you both and reaches for the parcel, ready to collect it when she has her hands free."
    "Lise can use the agreed ready-tray signal."
    :after #("wrap-smooth") :pattern "finish the ready signal with ?thing")

   (Beat "fold-detail" "discuss-folds" lise.id
    "Lise shows you how she folds a corner under each parcel. ‘I thought I'd put the ready one on the right,’ she says. ‘Then one tray tipped, and I looked at the folds instead of thinking.’ She presses a crease into the cloth. ‘I make the folds alike without noticing. That's useful for wrapping, not for telling the parcels apart.’"
    "Lise explained why the matching folds led her to the wrong conclusion."
    :after #("notice") :pattern "discuss the folds with ?thing")

   (Beat "cloth-detail" "discuss-cloth" lise.id
    "‘This cloth has carried a lot of wood,’ Lise says. She rubs a gray fold between her fingers. ‘I can shake it out and use it again. If I write today's job on it, tomorrow the word might be wrong.’ Tao suggests a bit of paper instead. Lise likes the idea of a separate sign, as long as everyone knows what it marks."
    "Lise explained why she wanted a separate sign."
    :after #("suggest-writing") :pattern "discuss the cloth with ?thing")

   (Beat "edge-detail" "discuss-edge" lise.id
    "Lise describes the edge you found in the left parcel. ‘My finger caught on a rough bit. That was enough to tell me I'd made a mistake.’ She curls her finger and smiles. ‘I don't need a big mark on the wood. I need to remember which tray holds it after the cloth is closed.’ Tao says he would have guessed from the fold too."
    "Lise described how she recognized the rough edge."
    :after #("open-left") :pattern "discuss the edge with ?thing")

   (Beat "wishes" "discuss-wishes" tao.id
    "Tao says he likes a sign that can move when a job changes. ‘A plant name usually stays with a plant. Here the place matters more than the name.’ Lise wants to find the finished board quickly; Tao wants his label back when the trays no longer need it. Neither wish decides which tray you should mark. They leave that choice to you."
    "Tao and Lise described what they want from a signal."
    :after #("open-right") :pattern "discuss the signal with ?thing")

   (Beat "loan-detail" "discuss-loan" tao.id
    "‘I'm lending it, not giving it away,’ Tao says. He likes that its face is still plain and hopes to use it for a plant another day. Lise agrees to tell him when she is finished with the tray signal. Tao points out that the label itself doesn't say rough or ready; the meaning is whatever everyone agrees before it is used."
    "Tao explained the loan and the need to agree on a meaning."
    :after #("borrow-label") :pattern "discuss the loan with ?thing")
   )
  :rooms [street.id "acorn-row" home.id]
  :closed [home.id]
  :cast {tao.id street.id lise.id street.id}
  :props {labels.id home.id
          left street.id right street.id
          left-wrap left right-wrap right
          rough None smooth None}
  :local {left (Entity "feature" "left tray" #("left tray")
                 "A low tray on the public path, with room beside its parcel.")
          right (Entity "feature" "right tray" #("right tray")
                  "A low tray on the public path, with room beside its parcel.")
          left-wrap (Entity "feature" "left parcel" #("left parcel")
                      "Gray cloth folded on the left tray.")
          right-wrap (Entity "feature" "right parcel" #("right parcel")
                       "Gray cloth folded on the right tray.")
          rough (Entity "feature" "rough board" #("rough board")
                  "A pale board with an edge that catches a fingertip.")
          smooth (Entity "feature" "smooth board" #("smooth board")
                   "A pale board with a smooth edge.")}
  :fixtures [left right left-wrap right-wrap rough smooth]
  :open-holders {left "on" right "on"}
  :aliases {tao.id #("tao") lise.id #("lise")
            labels.id #("label" "plant label" "plant labels")}
  :answers {"where are taos plant labels" label-place
            "what was lises first guess" first-guess
            "what did lise say about writing" writing-plan
            "what does the green label mean" signal-meaning
            "where is the rough board" rough-place
            "where is the smooth board" smooth-place}
  :village v))

(setv label-question "where are taos plant labels"
      common #("point out the parcels to lise"
               "where are taos plant labels"
               "suggest writing on the wraps to lise"
               "where are taos plant labels"
               "open the left parcel with lise"
               "where are taos plant labels"
               "open the right parcel with lise"
               "where are taos plant labels"
               "compare the boards with lise"
               "ask tao about his label"
               "wait for the label with tao"
               "where are taos plant labels"
               "borrow the label from tao"
               "where are taos plant labels")
      rough-route #("mark the rough place on left tray"
                    "where are taos plant labels"
                    "test the rough signal with lise"
                    "wrap the rough board with lise"
                    "where are taos plant labels"
                    "finish the rough signal with tao")
      smooth-route #("mark the ready place on right tray"
                     "where are taos plant labels"
                     "test the ready signal with lise"
                     "wrap the ready board with lise"
                     "where are taos plant labels"
                     "finish the ready signal with tao")
      walkthroughs {"rough-end" (+ common rough-route)
                    "smooth-end" (+ common smooth-route)}
      optional-common #("point out the parcels to lise"
                        "where are taos plant labels"
                        "discuss the folds with lise"
                        "suggest writing on the wraps to lise"
                        "discuss the cloth with lise"
                        "where are taos plant labels"
                        "open the left parcel with lise"
                        "where are taos plant labels"
                        "discuss the edge with lise"
                        "open the right parcel with lise"
                        "where are taos plant labels"
                        "discuss the signal with tao"
                        "compare the boards with lise"
                        "ask tao about his label"
                        "wait for the label with tao"
                        "where are taos plant labels"
                        "borrow the label from tao"
                        "where are taos plant labels"
                        "discuss the loan with tao")
      optional-walkthroughs {"rough-end" (+ optional-common rough-route)
                             "smooth-end" (+ optional-common smooth-route)})
