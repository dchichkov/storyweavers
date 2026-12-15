"A paper sleeve, a steel bottle, and two ways to keep them together."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bottle (v.fact "mina-soto-water-bottle")
      mina (v.fact "mina-soto")
      tom (v.fact "tom-soto")
      home (v.fact "maplefold-21-maple-drive")
      shop (v.fact "acorn-woodshop")
      road (v.fact "maple-drive")
      red (v.fact "red-sill"))

(assert (= (get mina.fields "pronouns") "she"))
(assert (= (get tom.fields "pronouns") "he"))
(assert (and (= (bottle.one "owner") mina.id)
             (bottle.allowed? "shift" mina.id)
             (= (bottle.attribute "base") "steel")))
(assert (and (= (get home.fields "access") "family")
             (= (get shop.fields "access") "staff")))
(assert (and (in red.id (road.targets "joins"))
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("mina-soto-water-bottle" "mina-soto" "tom-soto"
                     "maple-drive" "red-sill" "maplefold-21-maple-drive"
                     "acorn-woodshop")
      tray "mina-sleeve-tray"
      patch "mina-sleeve-patch"
      sleeve "mina-sleeve-paper"
      crease "mina-sleeve-crease"
      blocks "mina-sleeve-blocks"
      cradle "mina-sleeve-cradle")

(defn bottle-place [w]
  (at-item w bottle.id))

(defn sleeve-place [w]
  (at-item w sleeve))

(defn block-place [w]
  (at-item w blocks))

(defn cradle-place [w]
  (if (is (.get w.positions cradle) None)
    "The two blocks have not yet been set up as a cradle."
    (at-item w cradle)))

(defn crease-state [w]
  (cond
    (not (in "catch-sleeve" w.story))
      "The sleeve is on the tray. No crease on its underside is visible."
    (not (in "pin-sleeve" w.story))
      "The sleeve is on the patch with a crease showing on its underside."
    (in "trace-crease" w.story)
      "You followed the little crease before the sleeve was turned over. It is hidden now."
    True
      "A little crease showed when the sleeve fell. It is hidden now."))

(defn fit-state [w]
  (cond
    (in "support-fit" w.story)
      "The paper sleeve is around the bottle in the block cradle."
    (in "turn-fold" w.story)
      "The sleeve has been folded to its mark. It has not been wrapped around the bottle."
    (in "test-fit" w.story)
      "Tom tried the wrong side of the paper; the overlap slipped open."
    True
      "Tom has not yet tried the sleeve against the bottle."))

(defn plan-state [w]
  (cond
    (in "choose-support" w.story)
      "Mina chose to make a support from the two blocks."
    (in "choose-turns" w.story)
      "Mina chose to take turns holding the bottle and the paper."
    (in "settle-bottle" w.story)
      "The bottle is on the tray. Mina has not yet chosen turns or a support."
    (in "plan-work" w.story)
      "Mina is thinking about turns and a support. She has not chosen either."
    True
      "Mina has not yet settled on a way to fit the sleeve."))

(setv story-type
  (connected-story
    "Mina's Bottle and the Windward Fold"
    road.id
    "A paper sleeve jumps at the edge of a tray on Maple Drive. Tom reaches for it, but a gust lifts the loose end. Mina stands beside him with her small green water bottle in her hand. She wants a paper sleeve to fit its oval shape; Tom has brought a tray and two short wooden blocks outside. ‘That paper has other plans,’ he says."
    "Help Mina fit the sleeve, either by taking turns or by making a support."
    {"turn-end" #("sleeve-folded"
                  "Mina has the folded sleeve and her bottle. She can wrap the sleeve around it later.")
     "support-end" #("sleeve-supported"
                     "The sleeve is around Mina's bottle, which stands in the block cradle.")}
    #(
      (Beat "catch-sleeve" "catch-sleeve" tom.id
        "You reach with Tom, but the gust gets under the paper first. The sleeve flips off the tray and lands on the clear patch, underside up. A short crease catches the light near one end. ‘I thought I had it,’ Tom says. He looks at his empty hand, then at the paper. The two blocks stay where they are."
        "The catch failed; the sleeve fell with its underside showing."
        :reveal #(#(sleeve patch) #(crease sleeve))
        :pattern "catch the sleeve with ?thing")

      (Beat "trace-crease" "trace-crease" crease
        "You run a finger beside the short crease without flattening it. It crosses only one end of the paper, a little way in from the edge. Tom crouches to see. ‘There's the fold I made before the wind came,’ he says. ‘I can use that end to tell the sides apart.’ The paper is still underside up."
        "You saw Tom's small fold while the underside was showing."
        :after #("catch-sleeve")
        :pattern "trace ?thing with a finger")

      (Beat "pin-sleeve" "pin-sleeve" mina.id
        "Mina catches one end while you lift the other. Together you turn the sleeve face up and lay it on the tray; you hold the edge down with a finger. The little crease is underneath now. ‘Thank you,’ Mina says, quietly. Tom moves the blocks nearer the tray but leaves them on the patch. Mina keeps her bottle in her hand."
        "You and Mina returned the paper to the tray, hiding its underside."
        :after #("catch-sleeve")
        :reveal #(#(sleeve tray) #(crease None))
        :pattern "pin the sleeve with ?thing")

      (Beat "test-fit" "test-fit" tom.id
        "Tom takes the paper end and bends it toward the bottle while Mina holds the bottle upright. ‘This side, I think.’ He brings the ends together, but the overlap slips open at once. He has used the short side as the long side. Mina catches the paper on the tray. Tom laughs. ‘I should have looked before I bent it.’"
        "Tom tried the wrong side and the overlap slipped open."
        :after #("pin-sleeve")
        :pattern "test the fit with ?thing")

      (Beat "plan-work" "plan-work" mina.id
        "Mina turns the tray a little so everyone can see the long edges. ‘I want the paper to fit without covering the top,’ she says. ‘Holding the bottle and marking the paper at the same time is awkward.’ Tom offers to take turns with you. Mina points at the blocks: they could also make a place for the bottle to stand."
        "Mina considered taking turns or making a support."
        :after #("test-fit")
        :pattern "plan the work with ?thing")

      (Beat "settle-bottle" "settle-bottle" mina.id
        "Mina sets her bottle on the tray beside the paper. Its steel base makes a small sound against the flat surface. She keeps a hand near it as the breeze moves the loose end of the sleeve. ‘It's mine,’ she says, ‘and I'll move it when we need to. You can help with the paper or the blocks.’"
        "Mina placed her bottle on the tray and invited help."
        :after #("plan-work")
        :reveal #(#(bottle.id tray))
        :pattern "settle the bottle with ?thing")

      (Beat "choose-turns" "choose-turns" mina.id
        "‘Let's take turns,’ Mina says. She would rather feel the paper against the bottle than leave the bottle standing while they work. Tom offers to watch the overlap. You make room at the tray for Mina's hands and yours. The bottle and sleeve remain where they are for the moment; nobody has started the new fit yet."
        "Mina chose to take turns; neither object moved."
        :after #("settle-bottle")
        :group "work-choice"
        :pattern "offer turns to ?thing")

      (Beat "turn-brace" "turn-brace" mina.id
        "Mina lifts the bottle and holds it against the long edge of the sleeve. You press the paper flat on the tray while Tom marks where its end meets the other side. ‘There,’ he says, ‘not that short edge again.’ Mina tilts the bottle just enough for you to see the mark. She keeps hold of the bottle."
        "Mina lifted the bottle while you held the paper for Tom's mark."
        :after #("choose-turns")
        :reveal #(#(bottle.id mina.id))
        :pattern "steady the paper for ?thing")

      (Beat "turn-switch" "turn-switch" mina.id
        "‘My turn with the paper,’ Mina says. She sets the bottle back on the tray and lifts the sleeve. You keep a finger against the bottle so it does not roll while she lines up Tom's mark with the end. Tom watches the two edges instead of reaching across you. The paper is in Mina's hands; the bottle is on the tray."
        "Mina took the paper and returned the bottle to the tray."
        :after #("turn-brace")
        :reveal #(#(bottle.id tray) #(sleeve mina.id))
        :pattern "switch hands with ?thing")

      (Beat "turn-fold" "turn-fold" mina.id
        "Mina lays the sleeve back on the tray with the mark showing. You hold the end while she folds along the mark, pressing slowly from one edge to the other. Tom looks along the fold. ‘That gives it a neat edge,’ he says. Mina lifts her fingers, and the fold stays. The bottle remains beside the paper."
        "You and Mina folded the sleeve at Tom's mark."
        :after #("turn-switch")
        :reveal #(#(sleeve tray))
        :pattern "fold at the mark with ?thing")

      (Beat "turn-end" "turn-end" mina.id
        "Mina picks up the folded sleeve and her bottle, one in each hand. She leaves the fold as it is rather than trying to wrap the paper while standing in the breeze. ‘I'll put it around the bottle when I have a still place,’ she says. Tom tips the tray toward you in thanks, then catches himself and sets it level."
        "Mina took the folded sleeve and her bottle."
        :after #("turn-fold")
        :reveal #(#(sleeve mina.id) #(bottle.id mina.id))
        :pattern "finish the folded sleeve with ?thing")

      (Beat "choose-support" "choose-support" mina.id
        "Mina looks at the two short blocks. ‘Let's try a support. Then I can use both hands on the paper.’ Tom likes the idea of seeing the overlap without anyone's fingers in the way. You point out a clear part of the tray. The blocks are still on the patch, and Mina's bottle is still beside the sleeve."
        "Mina chose a block support; nothing moved yet."
        :after #("settle-bottle")
        :group "work-choice"
        :pattern "offer a support to ?thing")

      (Beat "build-support" "build-support" tom.id
        "You lift the blocks onto the tray and set them apart, leaving a small space between them. Tom nudges one end until the long sides are nearly parallel. ‘A cradle, not a box,’ he says. You press each block to see whether it stays where it is. Mina waits with her hand beside the bottle; she has not placed it between them yet."
        "You and Tom made a cradle from the two blocks."
        :after #("choose-support")
        :reveal #(#(cradle tray) #(blocks cradle))
        :pattern "build the cradle with ?thing")

      (Beat "support-bottle" "support-bottle" mina.id
        "Mina lifts her bottle and lowers it between the blocks. The oval bottle leans a little, but the blocks keep it from rolling across the tray. Tom starts to move a block closer; Mina stops him and tests the space with her fingers first. ‘This is enough,’ she says. The sleeve is still flat beside the cradle."
        "Mina placed her bottle in the block cradle."
        :after #("build-support")
        :reveal #(#(bottle.id cradle))
        :pattern "place the bottle with ?thing")

      (Beat "support-fit" "support-fit" mina.id
        "You hold one end of the paper while Mina brings the other around the bottle. Tom watches the long edge meet the overlap. This time it reaches. Mina folds the end down against the paper beneath it, and you press the fold with a fingertip. She lets go. The sleeve stays around the bottle between the two blocks."
        "You and Mina wrapped the sleeve around the supported bottle."
        :after #("support-bottle")
        :reveal #(#(sleeve cradle))
        :pattern "wrap the sleeve with ?thing")

      (Beat "support-end" "support-end" mina.id
        "Mina leans close to the tray and looks at the paper above the green bottle. ‘I can still reach the top,’ she says, pleased. Tom gives the cradle a light tap; the bottle stays between the blocks. Mina leaves it there while she smooths the paper edge. The breeze lifts a corner, then lets it fall back."
        "The wrapped bottle remains in the cradle."
        :after #("support-fit")
        :pattern "finish the supported sleeve with ?thing")

      (Beat "tom-mistake" "recall-mistake" tom.id
        "Tom holds his hands apart to show the way he first bent the paper. ‘I saw an edge and thought it was the long one. Then the ends wouldn't stay together.’ He smiles at Mina. ‘You caught the paper before it went off again.’ He is talking about that first try, not claiming anything about the sleeve's present place."
        "Tom described his earlier mistake."
        :after #("test-fit")
        :pattern "recall the first try with ?thing")

      (Beat "mina-bottle" "discuss-bottle" mina.id
        "Mina points out the dull green face of the bottle and its round steel base. ‘It's light enough for me to hold in one hand,’ she says. She wants the sleeve to leave the top clear so she can use the bottle for a drink. She has asked for help with the paper and blocks, not given the bottle away."
        "Mina explained what she wants from the sleeve."
        :after #("catch-sleeve")
        :pattern "discuss the bottle with ?thing")

      (Beat "tom-turns" "discuss-turns" tom.id
        "Tom shows you how he could watch the paper while you and Mina change hands. ‘One person can hold the bottle, and the other can hold the paper. Then change. I can make the mark when the ends meet.’ He rubs his fingers together. ‘It takes a little longer than three hands all reaching at once, but I can see better.’"
        "Tom described how taking turns could work."
        :after #("settle-bottle")
        :pattern "discuss taking turns with ?thing")

      (Beat "mina-wind" "discuss-wind" mina.id
        "Mina watches the edge of the tray for a moment. ‘The wind got under that loose end,’ she says. ‘A finger on the paper helped us get it back on the tray.’ She looks toward the houses and then back at Tom. ‘I don't mind working outside. I do mind having to run after the sleeve again.’"
        "Mina remembered how the loose end caught the wind."
        :after #("pin-sleeve")
        :pattern "discuss the wind with ?thing")

      (Beat "tom-edges" "discuss-edges" tom.id
        "Tom holds his hands up, one above the other, to show an overlap. ‘The end has to come past the other end, not just meet it,’ he says. ‘Then there's enough paper to fold down.’ He makes the shape again, more slowly. ‘I can watch for that while you work. Tell me if my hands are in your way.’"
        "Tom explained the overlap he wants to see."
        :after #("pin-sleeve")
        :pattern "discuss the edges with ?thing")
      )
    :rooms [road.id red.id home.id shop.id]
    :closed [home.id shop.id]
    :cast {mina.id road.id tom.id road.id}
    :props {bottle.id mina.id
            tray road.id patch road.id sleeve tray
            crease None blocks patch cradle None}
    :local {tray (Entity "feature" "the flat tray" #("tray")
                   "A flat tray with room for paper, a bottle, and two short blocks.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch beside the paved path.")
            sleeve (Entity "feature" "the paper sleeve" #("sleeve" "paper")
                     "A long piece of paper for a sleeve. One end can overlap the other.")
            crease (Entity "feature" "the little crease" #("crease")
                     "A short crease crosses one end of the underside of the paper.")
            blocks (Entity "feature" "the wooden blocks" #("blocks")
                     "Two short wooden blocks with flat sides.")
            cradle (Entity "feature" "the block cradle" #("cradle")
                     "The space between the two blocks makes a cradle for the bottle.")}
    :fixtures [bottle.id tray patch sleeve crease blocks cradle]
    :open-holders {tray "on" patch "on" sleeve "on" cradle "in"}
    :aliases {mina.id #("mina") tom.id #("tom") bottle.id #("bottle")}
    :details {road.id "The paved path on Maple Drive has a clear patch beside it. A light breeze comes along the street."
              red.id "Red Sill joins Maple Drive. The woodshop stands along this street."
              home.id "The Soto home stands on Maple Drive."
              shop.id "Acorn Woodshop stands on Red Sill."}
    :answers {"where is the bottle" bottle-place
              "where is the sleeve" sleeve-place
              "where are the blocks" block-place
              "where is the cradle" cradle-place
              "what happened to the crease" crease-state
              "how does the sleeve fit" fit-state
              "what is minas plan" plan-state}
    :village v))

(setv common
  #("catch the sleeve with tom"
    "pin the sleeve with mina soto"
    "test the fit with tom"
    "plan the work with mina"
    "settle the bottle with mina"))

(setv walkthroughs
  {"turn-end"
   (+ common
      #("offer turns to mina"
        "steady the paper for mina"
        "switch hands with mina"
        "fold at the mark with mina"
        "finish the folded sleeve with mina"))
   "support-end"
   (+ common
      #("offer a support to mina"
        "build the cradle with tom soto"
        "place the bottle with mina"
        "wrap the sleeve with mina"
        "finish the supported sleeve with mina"))})

(setv optional-common
  #("catch the sleeve with tom"
    "examine the little crease"
    "trace the crease with a finger"
    "discuss the bottle with mina"
    "pin the sleeve with mina"
    "discuss the wind with mina"
    "discuss the edges with tom"
    "test the fit with tom"
    "recall the first try with tom"
    "plan the work with mina"
    "settle the bottle with mina"
    "discuss taking turns with tom"))

(setv optional-walkthroughs
  {"turn-end"
   (+ optional-common
      #("offer turns to mina"
        "steady the paper for mina"
        "switch hands with mina"
        "fold at the mark with mina"
        "finish the folded sleeve with mina"))
   "support-end"
   (+ optional-common
      #("offer a support to mina"
        "build the cradle with tom"
        "place the bottle with mina"
        "wrap the sleeve with mina"
        "finish the supported sleeve with mina"))})
