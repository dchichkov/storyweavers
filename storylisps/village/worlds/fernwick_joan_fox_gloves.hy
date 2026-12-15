"Joan's gloves catch on a box in Cress Lane."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "joan-fox-gloves")
      joan (v.fact "joan-fox")
      ava (v.fact "ava-watt")
      home (v.fact "fernwick-31-cress-lane")
      lane (v.fact "cress-lane"))

(assert (and (= (gloves.attribute "base") "wool")
             (= (gloves.one "owner") joan.id)
             (= (gloves.one "kept-at") home.id)))
(assert (and (gloves.allowed? "shift" joan.id)
             (gloves.allowed? "lend" joan.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") lane.id)))
(assert (and (= (get joan.fields "pronouns") "she")
             (= (get ava.fields "pronouns") "she")
             (in ava.id (joan.targets "neighbor"))))
(assert (= (lane.attribute "access") "open"))

(setv entry-room lane.id
      anchor-facts #("joan-fox-gloves" "joan-fox" "ava-watt"
                     "fernwick-31-cress-lane" "cress-lane")
      box "fox-snag-box"
      near-patch "fox-snag-near-patch"
      far-patch "fox-snag-far-patch"
      tray "fox-snag-tray"
      strand "fox-snag-strand"
      card "fox-snag-card"
      needle "fox-snag-needle")

(defn seam-state [w]
  (cond
    (in "stitch-seam" w.story)
      "Joan has stitched the opened seam. The loose strand is separate from the gloves."
    (in "ease-snag" w.story)
      "The seam opened when Joan freed the gloves. It has not been stitched."
    True
      "A loop is caught on the box. The seam has not opened."))

(defn glove-place [w] (at-item w gloves.id))
(defn box-place [w] (at-item w box))
(defn strand-place [w] (at-item w strand))
(defn card-place [w] (at-item w card))

(defn joan-plan [w]
  (cond
    (in "keep-end" w.story)
      "Joan left the opened gloves and the strand on the card."
    (in "repair-end" w.story)
      "Joan stitched the seam and laid the gloves on the tray."
    (in "choose-evidence" w.story)
      "Joan chose to keep the opened seam and the strand for a closer look."
    (in "choose-repair" w.story)
      "Joan chose to stitch the seam now."
    (in "weigh-choices" w.story)
      "Joan is deciding whether to stitch the seam or keep it open for a closer look."
    True
      "Joan has not yet chosen what to do about the seam."))

(setv story-type
  (connected-story
    "The Green Loop on Ava's Box"
    lane.id
    "A soft snap comes from beside Ava's wooden box. Joan has caught a green wool loop on its corner, and she stops with her gloves in her hand. The loop is still caught. Ava crouches on the other side of the box and cannot see just where it has taken hold. A shallow tray rests nearby on the paved street."
    "Help Joan free her gloves, then follow her choice for the opened seam."
    {"repair-end" #("seam-stitched"
                    "Joan's green gloves rest on the tray, with the seam stitched. The loose strand remains on the box.")
     "keep-end" #("seam-kept-open"
                  "The gloves and the loose strand rest on the card, where Joan can look at them together.")}
    #(
      (Beat "ease-snag" "ease-snag" joan.id
        "You lift the caught loop away from the sharp corner while Joan eases her hand back. The wool holds for a moment, then gives with a tiny sound. Joan lowers the gloves onto a clear patch beside the box. A green strand stays caught on the wood. ‘Oh,’ she says, looking at the opened seam. ‘I thought that would come away whole.’"
        "The gloves came free with their seam open; a strand caught on the box."
        :reveal #(#(gloves.id near-patch) #(strand box))
        :pattern "ease the snag with ?thing")

      (Beat "notice-box" "notice-box" ava.id
        "Ava puts a hand on the box and looks at Joan. ‘I shifted it when I stopped here,’ she says. ‘I thought the corner was well away from you.’ She turns her head toward the little strand, but the box is between her and the opened seam. Joan gives the box a careful look. ‘Well, it was closer than either of us thought.’"
        "Ava admitted that she had shifted the box closer than she thought."
        :after #("ease-snag")
        :pattern "trace the catching edge with ?thing")

      (Beat "test-distance" "test-distance" ava.id
        "Ava reaches around the box, then stops short of the gloves. From her side she can see the green wool, but not the edge of the seam; the box is in the way. You try a different angle and find the same problem. ‘Let's move my box instead of reaching across it,’ Ava says. She waits for you to take the near side."
        "The box blocks a close view of the seam from Ava's side."
        :after #("notice-box")
        :pattern "test the distance with ?thing")

      (Beat "turn-box" "turn-box" ava.id
        "At Ava's nod, you take the near edge and she takes the far one. Together you slide the box onto the other clear patch and turn its caught corner toward you. The green strand travels with it, still hooked on the wood. The gloves stay where Joan laid them. ‘That's better,’ Ava says softly. There is now a clear way to the seam."
        "You and Ava moved the box to the other patch."
        :after #("test-distance")
        :reveal #(#(box far-patch))
        :pattern "shift the box with ?thing")

      (Beat "study-seam" "study-seam" joan.id
        "Joan picks up the pair and lays it on the shallow tray, with the opened seam on top. The green wool is soft under her fingers; a small gap runs along one glove. ‘I can stitch that,’ she says, ‘but once I do, the gap won't show in quite the same way.’ She leaves the pair on the tray for you and Ava to see."
        "Joan placed the gloves on the tray with the opened seam visible."
        :after #("turn-box")
        :reveal #(#(gloves.id tray))
        :pattern "study the seam with ?thing")

      (Beat "compare-strand" "compare-strand" ava.id
        "Ava bends over the turned box. The strand caught on its corner is green like Joan's gloves. You follow its line with a finger without pulling it, then compare it with the opened seam on the tray. ‘I can see the little hook in the wood now,’ Ava says. ‘I couldn't see that from where I was standing before we moved the box.’"
        "Ava compared the caught strand and the opened seam after the box moved."
        :after #("study-seam")
        :pattern "compare the strand with ?thing")

      (Beat "weigh-choices" "weigh-choices" joan.id
        "Joan holds out her cool hands. ‘I'd like my gloves warm and whole. I could stitch them now.’ She looks from the tray to the box. ‘But I also want to see how that corner caught the wool. If we leave the seam open and put the strand beside it, I can look at both later.’ Ava waits while Joan asks what you think."
        "Joan considered sewing now or keeping the opened seam and strand visible."
        :after #("compare-strand")
        :pattern "weigh the choices with ?thing")

      (Beat "choose-repair" "choose-repair" joan.id
        "‘Let's mend them now,’ you say. Joan nods and rubs her hands together. ‘Yes. I'd rather have them ready for my walk.’ Ava offers to keep the tray steady. The gloves remain where Joan put them, and the strand is still caught on the box. Joan has made her choice, but she has not yet taken out a needle or stitched anything."
        "Joan chose to repair the seam now."
        :after #("weigh-choices")
        :group "seam-choice"
        :pattern "choose the repair with ?thing")

      (Beat "prepare-needle" "prepare-needle" joan.id
        "Joan takes a needle and a short length of thread from her pocket. She lays the needle on the tray beside the gloves and passes the thread through its eye. Ava holds the tray at one edge while you keep the wool from rolling over. ‘There,’ Joan says, with a quick smile. ‘A small eye, but it didn't get away from me today.’"
        "Joan brought out and threaded a needle."
        :after #("choose-repair")
        :reveal #(#(needle tray))
        :pattern "prepare the needle with ?thing")

      (Beat "stitch-seam" "stitch-seam" joan.id
        "Joan takes up the gloves and needle. You hold the opened edges together while she makes small stitches along the gap, drawing the thread snug without pulling the wool out of shape. Ava watches the last stitch disappear into the green. Joan turns the glove in her hand. ‘That will keep my fingers warm,’ she says. She still holds the pair and the needle."
        "Joan stitched the seam while you held its edges."
        :after #("prepare-needle")
        :reveal #(#(gloves.id joan.id) #(needle joan.id))
        :pattern "stitch the seam with ?thing")

      (Beat "lay-repair" "lay-repair" joan.id
        "Joan sets the stitched pair back on the tray and puts her needle away. You can see the new line of stitches against the green wool. Ava looks toward the box. ‘The strand is still on the corner,’ she says. Joan nods; she chose to close the gap rather than keep its old shape. The gloves lie flat while she lets the thread settle."
        "Joan returned the stitched gloves to the tray."
        :after #("stitch-seam")
        :reveal #(#(gloves.id tray))
        :pattern "lay out the repair with ?thing")

      (Beat "repair-end" "repair-end" joan.id
        "Joan slips her fingers along the stitched edge, then leaves the gloves on the tray for a moment. ‘I know where to look if it catches again,’ she says. Ava gives the wooden corner a cautious glance and keeps her box on the other patch. Joan smiles at you. ‘A little less wool on that corner, and a little more warmth for me.’"
        "Joan finished the repair and left the gloves visible on the tray."
        :after #("lay-repair")
        :pattern "finish the repair with ?thing")

      (Beat "choose-evidence" "choose-evidence" joan.id
        "‘Keep the gap for now,’ you suggest. ‘Then we can see it beside the strand.’ Joan looks at her bare hands, then at the seam. ‘All right. I can be a little cool for a little while. I want to know what that corner did.’ The gloves remain on the tray and the strand remains on the box; choosing has moved neither one."
        "Joan chose to leave the seam open and keep the strand for comparison."
        :after #("weigh-choices")
        :group "seam-choice"
        :pattern "choose the open seam with ?thing")

      (Beat "set-card" "set-card" joan.id
        "Joan finds a plain card in her pocket and lays it on the tray beside the gloves. Its pale surface makes a good place to see the green strand. ‘No need to pull the seam any wider,’ she says. You turn the card so its long edge is near the gloves, leaving room for the strand. Joan keeps her hands clear of the opening."
        "Joan placed a card beside the gloves on the tray."
        :after #("choose-evidence")
        :reveal #(#(card tray))
        :pattern "set out the card with ?thing")

      (Beat "lift-strand" "lift-strand" ava.id
        "Ava steadies the box while you lift the loose green strand off its little wooden hook. It comes free without another sound. You lay it on the pale card, where it makes a small crooked line. Ava leans close. ‘I thought that was just a mark in the wood,’ she says. ‘It was wool all the time.’ The gloves remain beside the card."
        "You moved the strand from the box to the card."
        :after #("set-card")
        :reveal #(#(strand card))
        :pattern "lift the strand with ?thing")

      (Beat "place-evidence" "place-evidence" joan.id
        "Joan lifts her gloves by their cuffs and lays them on the card, with the opened seam close to the strand but not covering it. You can see the small gap and the separate line of wool at the same time. Ava bends down beside you. Joan points to the gap. ‘That's the bit I want to remember before I sew it shut.’"
        "Joan placed the opened gloves beside the strand on the card."
        :after #("lift-strand")
        :reveal #(#(gloves.id card))
        :pattern "place the gloves beside the strand with ?thing")

      (Beat "keep-end" "keep-end" joan.id
        "Joan studies the gap and the strand without touching either. ‘Now I can see how much came away,’ she says. Ava looks at the bare corner of her box and turns it away from the path. Joan leaves the gloves on the card for her closer look. She tucks her bare hands into her pockets and gives you a quick, pleased smile."
        "Joan kept the open seam and loose strand together for a closer look."
        :after #("place-evidence")
        :pattern "finish the close look with ?thing")

      (Beat "wool-talk" "wool-talk" joan.id
        "Joan rubs a thumb over her other palm. ‘They're wool,’ she says. ‘I like them because my hands get cold before the rest of me does.’ She holds her fingers up to the soft light, then folds them again. ‘A pair is a good thing. When one hand is warm and the other isn't, the cold one lets me know at once.’"
        "Joan explained why she values the wool gloves."
        :pattern "ask ?thing about the wool")

      (Beat "box-talk" "box-talk" ava.id
        "Ava taps the side of her box, away from its rough corner. ‘I was watching the open street when I shifted it,’ she says. ‘I didn't see the loop catch. I heard that little sound and thought it was the wood.’ She gives a small shake of her head. ‘Joan heard it too. I should have looked at the corner straight away.’"
        "Ava described what she noticed when she shifted the box."
        :after #("notice-box")
        :pattern "ask ?thing about the sound")

      (Beat "view-talk" "view-talk" ava.id
        "Ava crouches and holds her hands apart as if the box were still between them. ‘From that side I could see green, but I couldn't see where the wool went,’ she says. ‘I was ready to reach around and pull. Moving the box gave me a better view first.’ She looks at you. ‘I'm glad you took the other edge with me.’"
        "Ava described the view she had before the box moved."
        :after #("turn-box")
        :pattern "ask ?thing about the view")

      (Beat "seam-talk" "seam-talk" joan.id
        "Joan traces a short line in the air. ‘A seam joins two edges,’ she says. ‘When a loop catches, it can pull at that line instead of coming loose.’ She smiles at Ava. ‘I don't need to blame the box or my gloves. I do want to know which part caught, and I want to decide what happens to my own pair.’"
        "Joan explained why she wanted to make the choice herself."
        :after #("study-seam")
        :pattern "ask ?thing about the seam")
    )
    :rooms [lane.id home.id]
    :closed [home.id]
    :cast {joan.id lane.id ava.id lane.id}
    :props {gloves.id joan.id
            box near-patch
            near-patch lane.id
            far-patch lane.id
            tray lane.id
            strand None
            card None
            needle None}
    :local {
      box (Entity "feature" "Ava's wooden box" #("box")
            "A wooden box with a little hook at one corner.")
      near-patch (Entity "feature" "the near patch" #("near patch")
            "A clear patch of pavement beside the tray.")
      far-patch (Entity "feature" "the other patch" #("other patch")
            "A clear patch of pavement a short distance from the tray.")
      tray (Entity "feature" "the shallow tray" #("tray")
            "A shallow tray with a plain surface.")
      strand (Entity "feature" "the green strand" #("strand")
            "A short strand of green wool.")
      card (Entity "feature" "the pale card" #("card")
            "A plain card, pale enough to show green wool.")
      needle (Entity "feature" "the small needle" #("needle")
            "A small needle with an eye for thread.")}
    :details {gloves.id "Joan's pair of green wool gloves has gray trim."
              joan.id "Joan Fox has silver hair and a quick smile."
              ava.id "Ava Watt speaks softly and has a quick smile."
              lane.id "The paved lane runs past Joan's home. There is room beside the box and tray."}
    :aliases {joan.id #("joan")
              ava.id #("ava")
              gloves.id #("gloves")}
    :fixtures [gloves.id box near-patch far-patch tray strand card needle]
    :open-holders {near-patch "on" far-patch "on" box "on" tray "on" card "on"}
    :answers {"what happened to the seam" seam-state
              "where are joans gloves" glove-place
              "where is the box" box-place
              "where is the strand" strand-place
              "where is the card" card-place
              "what has joan chosen" joan-plan}
    :village v))

(setv common
  #("ask joan about the wool"
    "what happened to the seam"
    "ease the snag with joan"
    "what happened to the seam"
    "where are joans gloves"
    "trace the catching edge with ava"
    "test the distance with ava"
    "where is the box"
    "shift the box with ava"
    "where is the box"
    "study the seam with joan"
    "compare the strand with ava"
    "weigh the choices with joan"))

(setv repair-route
  #("choose the repair with joan"
    "what has joan chosen"
    "prepare the needle with joan"
    "stitch the seam with joan"
    "what happened to the seam"
    "where are joans gloves"
    "lay out the repair with joan"
    "where are joans gloves"
    "finish the repair with joan"))

(setv keep-route
  #("choose the open seam with joan"
    "what has joan chosen"
    "set out the card with joan"
    "where is the strand"
    "lift the strand with ava"
    "where is the strand"
    "place the gloves beside the strand with joan"
    "where are joans gloves"
    "finish the close look with joan"))

(setv walkthroughs
  {"repair-end" (+ common repair-route)
   "keep-end" (+ common keep-route)})

(setv optional-walkthroughs
  {"repair-end" (+ common
                   #("ask ava about the sound"
                     "ask ava about the view"
                     "ask joan about the seam")
                   repair-route)
   "keep-end" (+ common
                 #("ask ava about the sound"
                   "ask ava about the view"
                   "ask joan about the seam")
                 keep-route)})
