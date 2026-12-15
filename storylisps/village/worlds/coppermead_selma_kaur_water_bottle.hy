"A picture, a bottle, and a fold on Copper Way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "selma-kaur-water-bottle")
      selma (v.fact "selma-kaur")
      mira (v.fact "mira-kaur")
      home (v.fact "coppermead-21-copper-way")
      road (v.fact "copper-way")
      board "selma-fold-board"
      patch "selma-fold-patch"
      picture "selma-fold-picture"
      strip "selma-fold-strip"
      chalk "selma-fold-chalk")

(assert (= (bottle.one "owner") selma.id))
(assert (and (= (bottle.attribute "base") "steel")
             (= (bottle.attribute "loan") "ask")
             (bottle.allowed? "shift" selma.id)))
(assert (= (get home.fields "access") "family"))
(assert (= (home.one "street") road.id))
(assert (and (= (get selma.fields "pronouns") "she")
             (= (get mira.fields "pronouns") "she")
             (in mira.id (selma.targets "grandchild"))
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("selma-kaur-water-bottle" "selma-kaur" "mira-kaur"
                     "coppermead-21-copper-way" "copper-way"))

(defn bottle-place [w]
  (at-item w bottle.id))

(defn picture-place [w]
  (at-item w picture))

(defn strip-place [w]
  (at-item w strip))

(defn roll-story [w]
  (if (in "try-bottle" w.story)
    "Mira thought the bottle would stay on the paper. Selma set it down, but it rolled and the picture slipped off the board. The mark on the picture came from that fall."
    "Mira has not tried the bottle on the picture."))

(defn plan-story [w]
  (cond
    (in "turn-end" w.story) "Mira holds the folded picture. The bottle is on the patch."
    (in "support-end" w.story) "The folded picture is on the board, with the bottle in the folded strip."
    (in "press-fold" w.story) "The picture is folded on the board. Mira has not yet taken it."
    (in "lift-picture" w.story) "Mira is holding the picture for the first turn."
    (in "choose-turns" w.story) "Mira chose to take turns holding the picture. Nobody has lifted it for the turns yet."
    (in "fold-free-edge" w.story) "The bottle rests in the strip, and Mira has folded the free edge of the picture."
    (in "settle-bottle" w.story) "The bottle rests in the strip. The free edge still needs folding."
    (in "fold-strip" w.story) "The strip is folded on the board. Selma has not set the bottle in it yet."
    (in "choose-support" w.story) "Selma chose to make a support. The strip has not been folded yet."
    (in "compare-plans" w.story) "Mira and Selma have two ideas: take turns holding the picture, or fold the strip to support the bottle."
    True "Mira wants to fold her picture without rubbing the fresh chalk. Selma wants to help her keep the edges together."))

(defn bottle-story [w]
  (cond
    (in "settle-bottle" w.story) "Selma set her bottle in the folded strip herself."
    (in "lift-picture" w.story) "Selma set her bottle on the patch so that she could help with the picture."
    (in "recover-picture" w.story) "After the roll, Selma picked up her bottle herself."
    (in "try-bottle" w.story) "Selma tried the bottle on the picture; it rolled onto the patch."
    (in "suggest-bottle" w.story) "Selma said the bottle might roll, though she agreed to try setting it down herself."
    True "Selma brought her bottle from its shelf and is holding it."))

(setv story-type
 (connected-story
  "Selma's Rolling Weight" road.id
  "A broad sheet flips up from a board on Copper Way. Mira catches one corner before it can sail away, but a curl at the other end hides half her chalk picture. Selma stands beside her, holding her small tan water bottle. She brought it out from its shelf at home. Mira wants to fold the picture for June without rubbing out the birds."
  "Help Mira and Selma fold the picture, either by taking turns or by making a support for Selma's bottle."
  {"turn-end" #("picture-in-hand" "Mira carries the folded picture in her hands.")
   "support-end" #("picture-under-weight" "The folded picture stays on the board under Selma's supported bottle.")}
  #(
   (Beat "suggest-bottle" "suggest-bottle" selma.id
    "You suggest using the bottle to hold the picture down. Selma turns it in her hand. ‘It's light, and that round edge may roll. I'd rather have another hand on the paper.’ Mira looks at the broad sheet and says a bottle would leave everyone's hands free. Selma smiles. ‘We can try it once. I'll set my own bottle down.’"
    "Selma isn't sure the bottle will stay, but agrees to try it herself."
    :pattern "suggest the bottle to ?thing")

   (Beat "try-bottle" "try-bottle" mira.id
    "Mira points to the middle of the picture. Selma sets her bottle there, and for a breath it stays. ‘See?’ says Mira. Then the curled paper lifts; the bottle rolls off the board with a small clink. The sheet follows it onto the patch, leaving a gray streak across one bird. Mira's smile goes. ‘Oh. I thought it was flat enough.’"
    "The bottle rolled onto the patch and the picture followed it."
    :after #("suggest-bottle")
    :reveal #(#(bottle.id patch) #(picture patch))
    :pattern "try the bottle with ?thing")

   (Beat "recover-picture" "recover-picture" selma.id
    "You hold down the near corner while Selma lifts the picture back onto the board. Mira keeps the marked side up, away from the rough patch. Selma picks up her bottle and checks its round edge with her thumb. ‘There you are,’ she says to Mira, gently. ‘The bird still has a head. We can work around that streak.’"
    "Selma recovered the bottle and the picture is back on the board."
    :after #("try-bottle")
    :reveal #(#(picture board) #(bottle.id selma.id))
    :pattern "recover the picture with ?thing")

   (Beat "test-edge" "test-edge" mira.id
    "Mira lifts one edge and you hold the other. The long sides meet, but when she reaches for the middle, her end starts to curl back. She catches it with her elbow and laughs. ‘I need one more hand, not a longer arm.’ Selma holds the bottle clear and watches the chalk. The streak is near the edge, not across the fold."
    "Mira found that the long sheet needs a second pair of hands."
    :after #("recover-picture")
    :pattern "test the edge with ?thing")

   (Beat "compare-plans" "compare-plans" selma.id
    "Selma points to the strip of card on the patch. ‘We could fold that around the bottle so it can't roll, then let it hold one side.’ Mira has another idea. ‘Or we could take turns. One of us holds the ends while the other folds.’ You can help with either plan. Neither has moved the bottle or folded the card yet."
    "Selma and Mira offered a support or a turn at holding."
    :after #("test-edge")
    :pattern "compare the plans with ?thing")

   (Beat "choose-turns" "choose-turns" mira.id
    "You choose to take turns. Mira nods at once. ‘I want to hold it first. You can show me where the edges meet.’ Selma offers to press the fold when Mira is ready. For now the picture stays on the board, the strip stays on the patch, and Selma still holds her bottle. Mira spreads her fingers and waits for your signal."
    "Mira chose to hold the picture first; nothing has moved yet."
    :after #("compare-plans") :group "fold-choice"
    :pattern "choose turns with ?thing")

   (Beat "lift-picture" "lift-picture" mira.id
    "Selma sets her bottle on the patch to free her hands. At your signal, Mira lifts the picture from the board and holds it with the chalk facing her. You take the far corners between your fingers. ‘Don't let my birds fly away,’ she says. The paper bends between you, but both ends are held and the streak stays on the outside."
    "Selma set the bottle on the patch; Mira lifted the picture."
    :after #("choose-turns")
    :reveal #(#(bottle.id patch) #(picture mira.id))
    :pattern "lift the picture with ?thing")

   (Beat "line-corners" "line-corners" selma.id
    "You bring your two corners toward Mira's hands. Selma points from one edge to the other. ‘A little higher on your side. There, the ends meet.’ Mira keeps her grip while you adjust yours. The middle hangs loose between you; it isn't creased yet. Selma waits until both of you say you have the corners before reaching for the board."
    "The corners met while Mira and the visitor held the picture."
    :after #("lift-picture")
    :pattern "line the corners with ?thing")

   (Beat "press-fold" "press-fold" selma.id
    "Mira and you lower the matched edges onto the board. Selma presses the middle with the flat of her hand and runs it outward, first one way and then the other. The chalk makes a faint dry sound. Mira lifts her fingers only after Selma reaches them. The picture lies folded on the board, with its birds inside and the gray streak outside."
    "Selma pressed the fold while the others held the edges."
    :after #("line-corners")
    :reveal #(#(picture board))
    :pattern "press the fold with ?thing")

   (Beat "turn-end" "finish-turns" mira.id
    "Mira slides both hands under the folded picture and lifts it from the board. ‘June can open it herself,’ she says. Selma brushes a little chalk from her palm and looks at the bottle on the patch. ‘I'll pick that up in a moment.’ Mira holds her present close, careful not to squeeze the fold, and gives you a quick smile."
    "Mira took the folded picture; Selma's bottle remains on the patch."
    :after #("press-fold")
    :reveal #(#(picture mira.id))
    :pattern "finish the turns with ?thing")

   (Beat "choose-support" "choose-support" selma.id
    "You choose the card support. Selma looks again at the rounded edge of the bottle. ‘Then the card needs sides, not just a flat place to sit.’ Mira is not quite ready to give up on her first idea. ‘It did hold for a moment,’ she says. ‘Let's make it hold for longer.’ The bottle is still in Selma's hand; the strip is still on the patch."
    "Selma chose to make a support; the bottle and strip have not moved."
    :after #("compare-plans") :group "fold-choice"
    :pattern "choose a support with ?thing")

   (Beat "fold-strip" "fold-strip" mira.id
    "You pick up the strip and set it on the board beside the picture. Mira folds up one long side while you crease the other. The card makes a little trough, open at both ends. She presses the folds again with her thumbs. ‘That's a bed with very low sides,’ she says. Selma brings her bottle close, but does not put it down yet."
    "The visitor and Mira folded the strip into a trough on the board."
    :after #("choose-support")
    :reveal #(#(strip board))
    :pattern "fold the strip with ?thing")

   (Beat "settle-bottle" "settle-bottle" selma.id
    "You slide the folded strip onto the near edge of the picture. Selma sets her bottle in the trough, across the paper. It tips against one raised side and stops. Mira gives the board a tiny tap; the bottle moves a little but stays in the card. ‘Now it has somewhere to stop,’ she says. Selma leaves it there and frees both hands."
    "Selma set the bottle in the strip on the picture."
    :after #("fold-strip")
    :reveal #(#(bottle.id strip))
    :pattern "settle the bottle with ?thing")

   (Beat "fold-free-edge" "fold-free-edge" mira.id
    "With the bottle holding the near edge, you and Mira bring the free side across the picture. Selma points out where the corners meet, then presses the fold while you keep the paper straight. Mira watches the bottle rather than reaching for it. The card tips with the paper but holds it. The birds are inside the fold, and the gray streak is outside."
    "The picture was folded while the supported bottle held one edge."
    :after #("settle-bottle")
    :pattern "fold the free edge with ?thing")

   (Beat "support-end" "finish-support" selma.id
    "Selma smooths the folded picture beside the card, leaving her bottle in its little trough. Mira bends to look along the board. ‘It isn't going anywhere just now,’ she says. Selma agrees to leave it there while Mira finds a way to carry it to June. A breeze lifts one corner; the supported edge stays down, and the corner settles again."
    "The folded picture remains on the board under the supported bottle."
    :after #("fold-free-edge")
    :pattern "finish the support with ?thing")

   (Beat "picture-story" "hear-picture" mira.id
    "Mira points toward the birds in her picture, then catches herself before touching the chalk. ‘June stopped to listen to one singing this morning. I made three, so she can have a whole song.’ One bird has a very long mouth, and another has feet like little forked sticks. Mira says the long mouth is her favorite, even with the gray streak nearby."
    "Mira described the birds she drew for June."
    :after #("recover-picture")
    :pattern "ask ?thing about the birds")

   (Beat "bottle-history" "hear-bottle" selma.id
    "‘The bottle is mine,’ Selma says. ‘I brought it out from my shelf when we came to work on the picture.’ Its plain tan side has no mark to tell the top from the bottom at a glance. She shows you the rounded edge with a curve of her finger in the air. ‘I can shift it myself when we need to.’"
    "Selma described her bottle and where she brought it from."
    :after #("recover-picture")
    :pattern "ask ?thing about her bottle")

   (Beat "roll-memory" "hear-roll" mira.id
    "Mira rubs her thumb against a finger covered in chalk. ‘I saw it stay still at first, so I thought Selma was wrong. Then the paper moved under it.’ She looks at the streak she made when the picture fell. ‘I wish I'd waited another breath.’ Selma says the bird is still easy to see. Mira studies it and gives a small nod."
    "Mira recalled why she thought the bottle would stay."
    :after #("recover-picture")
    :pattern "ask ?thing about the roll")

   (Beat "chalk-mark" "mark-board" mira.id
    "Mira brings a short piece of chalk from her pocket. At your suggestion, she draws two small lines on a clear part of the board, one beside the other. ‘Those are the edges meeting,’ she says. You add a line between them for the fold. The chalk rests on the board afterward. The marks are a guide, not part of the picture."
    "Mira and the visitor made a fold guide on the board."
    :after #("recover-picture")
    :reveal #(#(chalk board))
    :pattern "mark a guide with ?thing")

   (Beat "hear-hands" "hear-hands" selma.id
    "Selma holds out her hands, palms up. ‘One pair can keep the ends together. Another can press the middle. Or a good support can take the place of one hand for a little while.’ Mira tries holding two corners in the air with one hand and reaching across with the other. She grins when her fingers fall short. ‘A very little while,’ she says."
    "Selma explained what the second pair of hands can do."
    :after #("test-edge")
    :pattern "ask ?thing about the hands")

   (Beat "hear-card" "hear-card" mira.id
    "Mira remembers finding the strip beside the board. ‘I kept it because it was long and clean. I didn't know what it was for yet.’ She traces a shallow angle in the air, then a sharper one. ‘If the sides are too low, the bottle can climb out. If they're too high, they might get in the way of the fold.’"
    "Mira considered the height of the card sides."
    :after #("compare-plans")
    :pattern "ask ?thing about the card")
  )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {selma.id road.id mira.id road.id}
  :props {bottle.id selma.id board road.id patch road.id
          picture board strip patch chalk None}
  :local {board (Entity "feature" "the low board" #("board")
                        "A broad, low board with room for a sheet of paper.")
          patch (Entity "feature" "the clear patch" #("patch")
                        "A clear patch beside the board on Copper Way.")
          picture (Entity "feature" "the bird picture" #("picture" "sheet")
                          "A broad sheet with Mira's chalk birds on it.")
          strip (Entity "feature" "the card strip" #("strip" "card")
                        "A long strip of card, broad enough for the small bottle.")
          chalk (Entity "feature" "the short chalk" #("chalk")
                        "A short piece of gray chalk.")}
  :fixtures [bottle.id board patch picture strip chalk]
  :open-holders {board "on" patch "on" strip "in"}
  :aliases {selma.id #("selma") mira.id #("mira") bottle.id #("bottle")}
  :answers {"where is selmas bottle" bottle-place
            "where is the picture" picture-place
            "where is the strip" strip-place
            "what happened when the bottle rolled" roll-story
            "what is the plan" plan-story
            "what did selma do with the bottle" bottle-story}
  :village v))

(setv q "where is selmas bottle"
      common #("suggest the bottle to selma"
               "where is selmas bottle"
               "try the bottle with mira"
               "where is selmas bottle"
               "recover the picture with selma"
               "where is selmas bottle"
               "test the edge with mira"
               "compare the plans with selma"
               "where is selmas bottle"))

(setv walkthroughs
 {"turn-end"
  (+ common #("choose turns with mira"
              "where is selmas bottle"
              "lift the picture with mira"
              "where is selmas bottle"
              "line the corners with selma"
              "where is selmas bottle"
              "press the fold with selma"
              "where is selmas bottle"
              "finish the turns with mira"
              "where is selmas bottle"))
  "support-end"
  (+ common #("choose a support with selma"
              "where is selmas bottle"
              "fold the strip with mira"
              "where is selmas bottle"
              "settle the bottle with selma"
              "where is selmas bottle"
              "fold the free edge with mira"
              "where is selmas bottle"
              "finish the support with selma"
              "where is selmas bottle"))})

(setv optional-walkthroughs
 {"support-end"
  (+ common #("ask mira about the birds"
              "ask selma about her bottle"
              "ask mira about the roll"
              "mark a guide with mira"
              "ask selma about the hands"
              "ask mira about the card"
              "choose a support with selma"
              "where is selmas bottle"
              "fold the strip with mira"
              "where is selmas bottle"
              "settle the bottle with selma"
              "where is selmas bottle"
              "fold the free edge with mira"
              "where is selmas bottle"
              "finish the support with selma"
              "where is selmas bottle"))})
